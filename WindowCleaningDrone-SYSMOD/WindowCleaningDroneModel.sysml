package WindowCleaningDroneModel {
    occurrence def WindowCleaningDroneProject {
        private import SYSMODLibrary::*;
        private import Views::asTreeDiagram;
        package 'WCD-ProblemSpace' {
            private import 'WCD-Stakeholders'::*;
            occurrence buildingFacadeMaintenance {
                doc 
                /* The recurring maintenance of glass façades on mid- and high-rise
                 * commercial buildings (offices, hotels, 5 to 40 floors), including
                 * the people who commission, perform and are affected by it. */
            }
            concern problemStatement {
                subject :> buildingFacadeMaintenance;
                doc 
                /* Glass façades of mid- and high-rise buildings must be cleaned several
                 * times a year. Today this is done by workers on rope access or in
                 * building maintenance units (gondolas). This is one of the most
                 * hazardous jobs in building maintenance, because falls from height are
                 * a leading cause of fatal work accidents. It is also slow: one high-rise
                 * façade ties up a crew for days to weeks. It is costly, it depends on
                 * wind and weather, and it disturbs occupants and blocks pedestrian areas
                 * below. Buildings without a permanent gondola need scaffolding or lifts
                 * brought in each time. Building owners and facility managers need façade
                 * glass cleaned to a consistent standard, more often and at lower cost,
                 * without putting people at height and without exposing the public below
                 * to falling objects or runoff. */
            }
            concern <'N-PB-1'> noFallingObjects {
                doc /* I don't want anything to fall on me from the façade work above. */
                subject :> buildingFacadeMaintenance;
                stakeholder :> publicBelow;
                frame problemStatement;
            }
            concern <'N-AA-1'> noCollisionWithBuildings {
                doc /* I don't want anything flying in the city to collide with a building. */
                subject :> buildingFacadeMaintenance;
                stakeholder :> aviationAuthority;
                frame problemStatement;
            }
            concern <'N-AA-2'> flyOnlyInControllableConditions {
                doc /* I want flights close to buildings to happen only in conditions where they stay under control. */
                subject :> buildingFacadeMaintenance;
                stakeholder :> aviationAuthority;
                frame problemStatement;
            }
            concern <'N-BO-1'> noWorkAtHeight {
                doc /* I want my façade cleaned without anyone having to work at height. */
                subject :> buildingFacadeMaintenance;
                stakeholder :> buildingOwner;
                frame problemStatement;
            }
            concern <'N-BO-2'> lowerCleaningCost {
                doc /* I want façade cleaning to cost me less than it does today. */
                subject :> buildingFacadeMaintenance;
                stakeholder :> buildingOwner;
                frame problemStatement;
            }
            concern <'N-FM-1'> noAccessEquipmentPerJob {
                doc /* I want to arrange a façade cleaning without bringing in scaffolding or lifts each time. */
                subject :> buildingFacadeMaintenance;
                stakeholder :> facilityManager;
                frame problemStatement;
            }
            concern <'N-CS-1'> shorterJobs {
                doc /* I want to clean a high-rise façade in hours, not days or weeks. */
                subject :> buildingFacadeMaintenance;
                stakeholder :> cleaningServiceCompany;
                frame problemStatement;
            }
            concern <'N-CS-2'> lessWeatherDowntime {
                doc /* I want to lose fewer working days to wind and weather than today. */
                subject :> buildingFacadeMaintenance;
                stakeholder :> cleaningServiceCompany;
                frame problemStatement;
            }
            concern <'N-DO-1'> overviewOfTheJob {
                doc /* I want to see at all times where the cleaning stands and whether anything is wrong. */
                subject :> buildingFacadeMaintenance;
                stakeholder :> droneOperator;
                frame problemStatement;
            }
            concern <'N-DO-2'> stopAtAnyTime {
                doc /* I want to be able to stop a cleaning job at any moment and leave everything safe. */
                subject :> buildingFacadeMaintenance;
                stakeholder :> droneOperator;
                frame problemStatement;
            }
            concern <'N-OC-1'> undisturbedWork {
                doc /* I don't want the cleaning to disturb my work behind the glass. */
                subject :> buildingFacadeMaintenance;
                stakeholder :> buildingOccupants;
                frame problemStatement;
            }
            concern <'N-OC-2'> knowWhenCleaningHappens {
                doc /* I want to know when the cleaning is happening at my window. */
                subject :> buildingFacadeMaintenance;
                stakeholder :> buildingOccupants;
                frame problemStatement;
            }
            concern <'N-OS-1'> nobodyAtRisk {
                doc /* I don't want any worker exposed to a fall from height while a façade is cleaned. */
                subject :> buildingFacadeMaintenance;
                stakeholder :> occupationalSafetyBody;
                frame problemStatement;
            }
            concern <'N-DP-1'> privacyBehindTheGlass {
                doc /* I don't want the privacy of people behind the glass violated by the cleaning. */
                subject :> buildingFacadeMaintenance;
                stakeholder :> dataProtectionOfficer;
                frame problemStatement;
            }
            package 'Base Architecture' {
                part def <'WCD-BA'> 'WindowCleaningDrone-BA' {
                    doc 
                    /* Base architecture: a tethered cleaning drone, supplied with purified
                     * water and power from a station on the roof, optionally fed by a
                     * station on the ground, and commanded from an operator console. */
                    part cleaningDrone : 'Parts Definitions'::CleaningDrone;
                    part tether : 'Parts Definitions'::Tether;
                    part roofStation : 'Parts Definitions'::RoofStation [1];
                    part groundStation : 'Parts Definitions'::GroundStation [0..1];
                    part operatorConsole : 'Parts Definitions'::OperatorConsole;
                }
                
                package 'Parts Definitions' {
                    part def CleaningDrone {
                        doc 
                        /* The flying unit that holds position in front of the façade and
                         * cleans the glass. */
                        part airframe : Airframe;
                        part propulsionUnits : PropulsionUnit [4..*];
                        part flightController : FlightController;
                        part facadeSensing : FacadeSensing;
                        part cleaningHead : CleaningHead;
                        part backupBattery : BackupBattery;
                    }
                    part def Airframe {
                        doc 
                        /* Carries all drone building blocks and the tether attachment;
                         * includes guards around the propellers. */
                    }
                    part def PropulsionUnit {
                        doc /* One motor with its propeller; produces lift and thrust. */
                    }
                    part def FlightController {
                        doc 
                        /* Stabilizes the drone and keeps it on its cleaning path in front of
                         * the façade. */
                    }
                    part def FacadeSensing {
                        doc 
                        /* Senses the distance to the glass and the drone's position on the
                         * façade, and detects opened windows and people in front of the
                         * drone. */
                    }
                    part def CleaningHead {
                        doc /* Sprays purified water onto the glass and scrubs it with a brush. */
                    }
                    part def BackupBattery {
                        doc 
                        /* Stores enough energy for a controlled landing when the tether
                         * supply fails; is charged from the tether in flight. */
                    }
                    part def Tether {
                        doc 
                        /* The single line between roof station and drone; carries purified
                         * water, electrical energy and data. */
                    }
                    part def RoofStation {
                        doc 
                        /* Everything that must be above the drone: it holds the tether's
                         * weight, pays it out and in, and feeds water and power into it. */
                        part tetherWinch : TetherWinch;
                        part roofAnchor : RoofAnchor;
                        part bufferTank : BufferTank;
                        part powerDistribution : PowerDistribution;
                    }
                    part def TetherWinch {
                        doc /* Pays the tether out and reels it in as the drone moves. */
                    }
                    part def RoofAnchor {
                        doc 
                        /* Fixes the roof station to the building and carries the tether's
                         * weight. */
                    }
                    part def BufferTank {
                        doc 
                        /* Holds a reserve of purified water above the drone, so that gravity
                         * supplies the pressure. */
                    }
                    part def PowerDistribution {
                        doc /* Feeds electrical energy into the tether. */
                    }
                    part def GroundStation {
                        doc 
                        /* The heavy supply equipment, placed where mains water, a drain and
                         * vehicle access are: it treats the water and supplies water and power
                         * up to the roof station. Only needed where the roof has no treated
                         * water and power of its own. */
                        part waterTreatment : WaterTreatment;
                        part supplyTank : SupplyTank;
                        part waterPump : WaterPump;
                        part powerSupply : PowerSupply;
                    }
                    part def WaterTreatment {
                        doc 
                        /* Purifies mains water so the glass dries without spots and without
                         * detergent. */
                    }
                    part def SupplyTank {
                        doc /* Stores purified water at ground level. */
                    }
                    part def WaterPump {
                        doc /* Lifts purified water up to the roof station. */
                    }
                    part def PowerSupply {
                        doc /* Provides electrical energy from the mains or a generator. */
                    }
                    part def OperatorConsole {
                        doc 
                        /* The tablet or remote with which the operator plans, starts,
                         * supervises and stops a cleaning job. */
                    }
                }
            }

        }
        package 'WCD-Stakeholders' {
            doc
            /* Step 3 (Stakeholder Analysis), as agreed in the customer workshop.
             * priority = risk * effort is the SYSMOD elicitation priority: risk is
             * the harm if a stakeholder is ignored, effort the work needed to elicit
             * their needs. It is not raw importance. */
            part buildingOwner : Stakeholder {
                doc /* Pays for façade cleaning and decides whether the drone replaces rope access or the gondola. */
                attribute :>> risk = LevelKind::high;
                attribute :>> effort = LevelKind::medium;
                attribute :>> category = StakeholderCategoryKind::requirementOwner;
            }
            part facilityManager : Stakeholder {
                doc /* Schedules the cleaning, grants roof access and deals with complaints from tenants. */
                attribute :>> risk = LevelKind::high;
                attribute :>> effort = LevelKind::low;
                attribute :>> category = StakeholderCategoryKind::user;
            }
            part cleaningServiceCompany : Stakeholder {
                doc /* Buys and operates the drones and carries the liability for every job. */
                attribute :>> risk = LevelKind::high;
                attribute :>> effort = LevelKind::medium;
                attribute :>> category = StakeholderCategoryKind::requirementOwner;
            }
            part droneOperator : Stakeholder {
                doc /* Plans, starts, supervises and stops a cleaning job from the operator console. */
                attribute :>> risk = LevelKind::high;
                attribute :>> effort = LevelKind::medium;
                attribute :>> category = StakeholderCategoryKind::user;
            }
            part buildingOccupants : Stakeholder {
                doc /* Work behind the glass while the drone cleans it, and notice noise, water and a drone at the window. */
                attribute :>> risk = LevelKind::medium;
                attribute :>> effort = LevelKind::medium;
                attribute :>> category = StakeholderCategoryKind::other;
            }
            part publicBelow : Stakeholder {
                doc /* Pedestrians and traffic beneath the façade who could be hit by falling parts or runoff. */
                attribute :>> risk = LevelKind::high;
                attribute :>> effort = LevelKind::high;
                attribute :>> category = StakeholderCategoryKind::other;
            }
            part aviationAuthority : Stakeholder {
                doc /* Approves flying a drone in urban airspace close to a building. */
                attribute :>> risk = LevelKind::high;
                attribute :>> effort = LevelKind::high;
                attribute :>> category = StakeholderCategoryKind::requirementOwner;
            }
            part occupationalSafetyBody : Stakeholder {
                doc /* Sets the rules for work at height and checks that nobody is put at risk. */
                attribute :>> risk = LevelKind::high;
                attribute :>> effort = LevelKind::medium;
                attribute :>> category = StakeholderCategoryKind::expert;
            }
            part dataProtectionOfficer : Stakeholder {
                doc /* Makes sure the drone's cameras, which look into offices, respect occupants' privacy. */
                attribute :>> risk = LevelKind::medium;
                attribute :>> effort = LevelKind::high;
                attribute :>> category = StakeholderCategoryKind::expert;
            }
        }
        package 'WCD-Requirements' {
            doc
            /* Step 4 (Requirements). Every requirement frames the stakeholder needs it
             * serves. The subject is the system itself, typed by the base architecture,
             * because the system context (Step 5) does not exist yet. Numbers are the
             * workshop's proposals: the wind limit was set by the room, the others
             * were suggested and accepted for review. */
            private import 'WCD-ProblemSpace'::*;
            private import 'WCD-ProblemSpace'::'Base Architecture'::*;
            private import ISQ::*;
            private import SI::*;
            requirement <'R-1'> cleanWithoutPeopleAtHeight {
                doc /* The system shall clean façade glass without any person working at height. */
                subject wcd : 'WindowCleaningDrone-BA';
                frame noWorkAtHeight;
                frame nobodyAtRisk;
            }
            requirement <'R-2'> containFallingParts {
                doc /* The system shall keep any part that comes loose within the cordoned-off area below the work area. */
                subject wcd : 'WindowCleaningDrone-BA';
                frame noFallingObjects;
            }
            requirement <'R-3'> avoidBuildingContact {
                doc
                /* The system shall touch the building with nothing but the cleaning head,
                 * and shall detect opened windows and keep clear of them. */
                subject wcd : 'WindowCleaningDrone-BA';
                frame noCollisionWithBuildings;
            }
            requirement <'R-4'> windLimit {
                doc
                /* The system shall clean only at wind speeds up to 5 m/s, and shall
                 * land safely when the wind exceeds it. */
                subject wcd : 'WindowCleaningDrone-BA';
                frame flyOnlyInControllableConditions;
                frame lessWeatherDowntime;
                attribute maxWindSpeed : SpeedValue;
                require constraint { maxWindSpeed <= 5 [m/s] }
            }
            requirement <'R-5'> cleaningRate {
                doc /* The system shall clean at least 200 m² of façade glass per hour of operation. */
                subject wcd : 'WindowCleaningDrone-BA';
                frame shorterJobs;
                attribute cleanedArea : AreaValue;
                attribute operatingTime : DurationValue;
                require constraint { cleanedArea / operatingTime >= 200 [m^2/h] }
            }
            requirement <'R-6'> noTemporaryAccessEquipment {
                doc /* The system shall operate from the roof without scaffolding, lifts or other temporary access equipment. */
                subject wcd : 'WindowCleaningDrone-BA';
                frame noAccessEquipmentPerJob;
            }
            requirement <'R-7'> stopToSafeState {
                doc
                /* On a stop command, the system shall stop spraying and hold a safe
                 * position clear of the façade within 2 s. */
                subject wcd : 'WindowCleaningDrone-BA';
                frame stopAtAnyTime;
                frame noFallingObjects;
                attribute stopTime : DurationValue;
                require constraint { stopTime <= 2 [s] }
            }
            requirement <'R-8'> jobStatusDisplay {
                doc /* The system shall show the operator the drone's position, the cleaning progress and any fault, continuously. */
                subject wcd : 'WindowCleaningDrone-BA';
                frame overviewOfTheJob;
            }
            requirement <'R-9'> noIdentifiableImages {
                doc /* The system shall not record or keep any image in which a person can be identified. */
                subject wcd : 'WindowCleaningDrone-BA';
                frame privacyBehindTheGlass;
            }
            requirement <'R-10'> noiseLimit {
                doc
                /* The system shall cause no more than 55 dB(A) inside a room behind the
                 * closed window being cleaned (limit for office work, ASR A3.7). */
                subject wcd : 'WindowCleaningDrone-BA';
                frame undisturbedWork;
                attribute indoorSoundLevel : SoundPressureLevelValue;
                require constraint { indoorSoundLevel <= 55 [dB] }
            }
            requirement <'R-11'> lowerCostPerArea {
                doc
                /* The cost per m² cleaned shall be at most 80 % of the cost of rope-access
                 * cleaning of the same façade. */
                subject wcd : 'WindowCleaningDrone-BA';
                frame lowerCleaningCost;
                attribute costRatio : ScalarValues::Real;
                require constraint { costRatio <= 0.8 }
            }
            requirement <'R-12'> warnOccupants {
                doc
                /* The system shall warn the occupants behind a window before and while
                 * it cleans that window. */
                subject wcd : 'WindowCleaningDrone-BA';
                frame knowWhenCleaningHappens;
            }
        }
        package 'WCD-ItemsDefinitions' {
            doc /* Step 5 (System Context): the things that cross the system boundary. */
            item def OperatorCommand {
                doc /* What the operator tells the system: plan, start, pause or stop a cleaning job. */
            }
            item def JobStatus {
                doc /* What the system tells the operator: drone position, cleaning progress and faults. */
            }
            item def Water {
                doc /* Water as a substance, the general kind of every water flow in the model. */
            }
            item def MainsWater :> Water {
                doc /* Untreated water from the building's or the city's mains. */
            }
            item def PurifiedWater :> Water {
                doc /* Water purified so the glass dries without spots and without detergent. */
            }
            item def Wastewater :> Water {
                doc /* Water rejected by the water treatment, returned to a drain. */
            }
            item def ElectricalEnergy {
                doc /* Electrical energy, the general kind of every electrical flow in the model. */
            }
            item def ACElectricalEnergy :> ElectricalEnergy {
                doc /* Alternating-current electrical energy from the mains. */
            }
            item def ContactForce {
                doc /* The force with which the cleaning head presses on the glass. */
            }
            item def SensingReflection {
                doc
                /* Energy reflected by the façade and by opened windows, from which the
                 * system senses distance and obstacles. The sensing principle (light,
                 * ultrasound, radar) is decided later. */
            }
            item def MechanicalLoad {
                doc /* The force the system exerts on its anchor point on the roof. */
            }
            item def AirFlow {
                doc /* The moving air (wind) that acts on the drone. */
            }
            item def OccupantWarning {
                doc /* A signal the occupants can perceive, telling them that cleaning is under way at their window. */
            }
            item def AcousticEnergy {
                doc /* Sound emitted by the system, reaching the occupants through the glass. */
            }
        }
        package 'WCD-PortDefinitions' {
            doc /* Step 5 (System Context): one port per actor, directions seen from the system. */
            private import 'WCD-ItemsDefinitions'::*;
            port def OperatorPort {
                in item command : OperatorCommand;
                out item status : JobStatus;
            }
            port def WaterSupplyPort {
                in item water : MainsWater;
            }
            port def PowerGridPort {
                in item energy : ACElectricalEnergy;
            }
            port def DrainPort {
                out item wastewater : Wastewater;
            }
            port def FacadePort {
                out item cleaningWater : PurifiedWater;
                out item brushForce : ContactForce;
                in item reflection : SensingReflection;
            }
            port def RoofPort {
                out item anchorLoad : MechanicalLoad;
            }
            port def AtmospherePort {
                in item wind : AirFlow;
            }
            port def OccupantPort {
                out item warning : OccupantWarning;
                out item noise : AcousticEnergy;
            }
        }
        package 'WCD-Context' {
            doc
            /* Step 5 (System Context). Actors that are stakeholders subset the
             * stakeholder usage (qualified name, no wildcard import); the other actors
             * stand alone. The public below is a stakeholder but not an actor: nothing
             * is meant to cross to them, which requirement R-2 makes a rule. */
            private import 'WCD-ProblemSpace'::'Base Architecture'::*;
            private import 'WCD-PortDefinitions'::*;
            part systemContext {
                part droneOperator :> 'WCD-Stakeholders'::droneOperator {
                    doc /* The drone operator as actor: commands the job, receives its status. */
                    port systemPort : ~OperatorPort;
                }
                part buildingOccupants :> 'WCD-Stakeholders'::buildingOccupants {
                    doc /* The building occupants as actor: are warned of the cleaning and hear it. */
                    port systemPort : ~OccupantPort;
                }
                part waterSupply {
                    doc /* The mains water connection of the building or the street. */
                    port systemPort : ~WaterSupplyPort;
                }
                part powerGrid {
                    doc /* The mains power connection of the building or the street. */
                    port systemPort : ~PowerGridPort;
                }
                part drain {
                    doc /* A drain that takes the wastewater from the water treatment. */
                    port systemPort : ~DrainPort;
                }
                part facadeGlass {
                    doc /* The glass façade being cleaned, including its windows. */
                    port systemPort : ~FacadePort;
                }
                part buildingRoof {
                    doc /* The roof of the building, which carries the roof station and the tether. */
                    port systemPort : ~RoofPort;
                }
                part atmosphere {
                    doc /* The air around the building, in which the drone flies. */
                    port systemPort : ~AtmospherePort;
                }
                part systemOfInterest : 'WindowCleaningDrone-BA' {
                    doc
                    /* The Window Cleaning Drone cleans the glass façades of mid- and
                     * high-rise buildings without anyone working at height. A drone on a
                     * tether holds position in front of the façade, sprays purified water
                     * and scrubs the glass, supplied with water and power from a station
                     * on the roof, which an optional station on the ground can feed. An
                     * operator plans, starts, supervises and stops each job from a console. */
                    port operatorPort : OperatorPort;
                    port occupantPort : OccupantPort;
                    port waterSupplyPort : WaterSupplyPort;
                    port powerGridPort : PowerGridPort;
                    port drainPort : DrainPort;
                    port facadePort : FacadePort;
                    port roofPort : RoofPort;
                    port atmospherePort : AtmospherePort;
                }
                interface connect droneOperator.systemPort to systemOfInterest.operatorPort;
                interface connect systemOfInterest.occupantPort to buildingOccupants.systemPort;
                interface connect waterSupply.systemPort to systemOfInterest.waterSupplyPort;
                interface connect powerGrid.systemPort to systemOfInterest.powerGridPort;
                interface connect systemOfInterest.drainPort to drain.systemPort;
                interface connect systemOfInterest.facadePort to facadeGlass.systemPort;
                interface connect systemOfInterest.roofPort to buildingRoof.systemPort;
                interface connect atmosphere.systemPort to systemOfInterest.atmospherePort;
            }
        }
        package 'WCD-UseCases' {
            doc
            /* Step 6 (Use Cases). Subject and actors subset the system context.
             * Each use case refines the requirements it addresses; satisfaction
             * comes only in Step 9. R-9 (no identifiable images) and R-11 (cost)
             * are qualities of the whole system and are refined by no use case. */
            private import 'WCD-Context'::*;
            private import 'WCD-Requirements'::*;
            private import ModelingMetadata::*;
            use case <'UC-1'> 'clean a façade' {
                subject theSystem :> systemContext.systemOfInterest;
                actor theOperator :> systemContext.droneOperator;
                actor theFacade :> systemContext.facadeGlass;
                actor theOccupants :> systemContext.buildingOccupants;
                actor theAtmosphere :> systemContext.atmosphere;
                actor theRoof :> systemContext.buildingRoof;
                actor theWaterSupply :> systemContext.waterSupply;
                actor thePowerGrid :> systemContext.powerGrid;
                actor theDrain :> systemContext.drain;
                objective {
                    doc
                    /* The operator wants a façade cleaned without anyone at height:
                     * the system works its way across the glass, warns the occupants
                     * at each window, and reports progress. When the wind rises above
                     * the limit, the system interrupts the cleaning and lands safely;
                     * the interruption is part of this use case, not a use case of
                     * its own. */
                }
                #refinement dependency 'clean a façade'
                    to cleanWithoutPeopleAtHeight, containFallingParts, avoidBuildingContact,
                       windLimit, cleaningRate, noTemporaryAccessEquipment, jobStatusDisplay,
                       noiseLimit, warnOccupants;
            }
            use case <'UC-2'> 'stop a cleaning job' {
                subject theSystem :> systemContext.systemOfInterest;
                actor theOperator :> systemContext.droneOperator;
                actor theFacade :> systemContext.facadeGlass;
                actor theOccupants :> systemContext.buildingOccupants;
                actor theAtmosphere :> systemContext.atmosphere;
                actor theRoof :> systemContext.buildingRoof;
                actor thePowerGrid :> systemContext.powerGrid;
                objective {
                    doc
                    /* The operator wants to stop a running job at any moment, as a
                     * normal stop or an emergency stop, and leave everything safe:
                     * spraying stops, the drone backs off from the façade and holds a
                     * safe position, and nothing falls. */
                }
                #refinement dependency 'stop a cleaning job'
                    to stopToSafeState, containFallingParts;
            }
            use case <'UC-3'> 'set up at a building' {
                subject theSystem :> systemContext.systemOfInterest;
                actor theOperator :> systemContext.droneOperator;
                actor theRoof :> systemContext.buildingRoof;
                actor theWaterSupply :> systemContext.waterSupply;
                actor thePowerGrid :> systemContext.powerGrid;
                actor theDrain :> systemContext.drain;
                objective {
                    doc
                    /* The operator wants the system ready to clean at a new building:
                     * the roof station is mounted and anchored, the supply connections
                     * are made, and the buffer tank on the roof is filled with
                     * purified water. */
                }
                #refinement dependency 'set up at a building'
                    to noTemporaryAccessEquipment;
            }
        }
    }
}
package SYSMODLibrary {
    enum def LevelKind :> ScalarValues::Integer {
        high = 3;
        medium = 2;
        low = 1;
    }
    enum def StakeholderCategoryKind {
        user;
        requirementOwner;
        expert;
        other;
    }
    part def Stakeholder {
        attribute risk : LevelKind;
        attribute effort : LevelKind;
        attribute priority = risk * effort;
        attribute category : StakeholderCategoryKind;
    }
}
